From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible-doctor: init at 1.2.1
Date: Wed, 23 Mar 2022 02:37:02 +0000
Message-ID: <165289.rc832793364@nixpkgs.nixlore.dev>
In-Reply-To: <165289.patch.0ef218c4a12d@nixpkgs.nixlore.dev>
References: <165289@nixpkgs.nixlore.dev> <165289.patch.0ef218c4a12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165289#discussion_r832793364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-doctor/default.nix b/pkgs/development/python-modules/ansible-doctor/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Annotation based documentation for your Ansible roles";
> +    homepage = "https://github.com/thegeeklab/ansible-doctor";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [
> +      tboerger
> +    ];

```suggestion
    maintainers = with maintainers; [ tboerger ];
```
