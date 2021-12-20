From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 20 Dec 2021 00:44:50 +0000
Message-ID: <142758.c997498443@nixpkgs.nixlore.dev>
In-Reply-To: <142758@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#issuecomment-997498443
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Turns out that no, `DynamicUser` cannot be enabled, this causes a "Permission denied" exception in Synapse. If you know a way to fix it, please let me know. I already checked the permissions, and they look correct to me (755, heisenbridge:matrix-synapse). Otherwise, I'll simply revert that change to have a dedicated user and group `heisenbridge`.
