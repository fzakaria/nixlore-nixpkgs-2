From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add udev rules
Date: Tue, 23 Aug 2022 14:28:45 +0000
Message-ID: <188025.rc952703104@nixpkgs.nixlore.dev>
In-Reply-To: <188025.patch.b66cc6ba2414@nixpkgs.nixlore.dev>
References: <188025@nixpkgs.nixlore.dev> <188025.patch.b66cc6ba2414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188025#discussion_r952703104
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/rpcs3/99-ds4-controllers.rules b/pkgs/applications/emulators/rpcs3/99-ds4-controllers.rules
> @@ -0,0 +1,14 @@
> +# DualShock 4 over USB

I have this exact snippet in my `services.udev.extraRules` and can confirm it works.
