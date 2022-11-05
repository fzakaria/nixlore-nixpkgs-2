From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus Node Exporter doesn't output interface stats
Date: Sat, 05 Nov 2022 19:27:10 +0000
Message-ID: <199201.c1304617324@nixpkgs.nixlore.dev>
In-Reply-To: <199201@nixpkgs.nixlore.dev>
References: <199201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199201#issuecomment-1304617324
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, confirmed, updated to nixos-unstable and ran into this error. I can confirm the fix works, thanks for providing it.

FYI this seems to be a recurring theme in NixOS, people being [overzealous with systemd hardening](https://github.com/NixOS/nixpkgs/pull/141823/files) and enabling all available restrictions without thinking much about the consequences for users. Please be mindful when tweaking systemd service restrictions.

---

![annotely_image](https://user-images.githubusercontent.com/81353/200137496-c05d25a6-a62f-4040-81f0-c95031eb83ed.png)
