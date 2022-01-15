From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logiops: init at 0.2.3
Date: Sat, 15 Jan 2022 18:50:53 +0000
Message-ID: <154813.rc785341587@nixpkgs.nixlore.dev>
In-Reply-To: <154813.patch.a087d563bc07@nixpkgs.nixlore.dev>
References: <154813@nixpkgs.nixlore.dev> <154813.patch.a087d563bc07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154813#discussion_r785341587
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/logiops/default.nix b/pkgs/tools/system/logiops/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postFixup = ''
> +    sed -i -e 's|/bin/kill|${util-linux}/bin/kill|g' $out/share/systemd/system/*.service
> +  '';
> +
> +  meta = with lib; {
> +    description = "An unofficial userspace driver for HID++ Logitech devices";
> +    homepage = "https://github.com/PixlOne/logiops";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
