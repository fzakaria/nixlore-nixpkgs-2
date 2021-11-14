From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Sun, 14 Nov 2021 14:19:29 +0000
Message-ID: <141018.c968299635@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#issuecomment-968299635
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question (not sure if this fits here, but no idea where to ask). Do you think we could add an `extraConfig` attribute? For example, on my private Nextcloud instance, I use `'localstorage.allowsymlinks' => true`, and I had to add it manually to `config.php`.
