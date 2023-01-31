From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: init at 1.4.2
Date: Tue, 31 Jan 2023 14:20:36 +0000
Message-ID: <212142.c1410443147@nixpkgs.nixlore.dev>
In-Reply-To: <212142@nixpkgs.nixlore.dev>
References: <212142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212142#issuecomment-1410443147
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok. The copy worked for me. I thought that since it is there in the nix store at `/nix/store/kvh10q70l875s52406ag7ym5qlq2jzry-apx-1.4.2/etc/apx/config.json`, apx would find it. Can we create that copy to '/etc/apx/config.json' in postInstallation? That way it would find it and we can still edit the file since it would be out of the store (provided I understand correctly).
