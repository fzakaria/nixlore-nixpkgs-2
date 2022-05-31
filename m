From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Tue, 31 May 2022 16:35:08 +0000
Message-ID: <169960.c1142366067@nixpkgs.nixlore.dev>
In-Reply-To: <169960@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#issuecomment-1142366067
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best course of action here is to still override wlroots without building the bundled version as there are issues with building the bundled version on nix: https://github.com/vaxerski/Hyprland/pull/86#issuecomment-1141908574.
