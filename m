From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Thu, 07 Oct 2021 19:22:06 +0000
Message-ID: <138849.rc724466848@nixpkgs.nixlore.dev>
In-Reply-To: <138849.patch.07a666040bf0@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.patch.07a666040bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r724466848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  pythonImportsCheck = [ "molecule" ];
> +
> +  meta = {
> +    description = "Molecule aids in the development and testing of Ansible roles";
> +    homepage = "https://github.com/ansible-community/molecule";
> +    maintainers = with lib.maintainers; [ ilpianista ];
> +    license = lib.licenses.mit;

```suggestion
  meta = with lib; {
    description = "Molecule aids in the development and testing of Ansible roles";
    homepage = "https://github.com/ansible-community/molecule";
    maintainers = with maintainers; [ ilpianista ];
    license = licenses.mit;
```
