From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard client unstoppable?
Date: Mon, 25 Jan 2021 03:36:13 +0000
Message-ID: <110559.c766518238@nixpkgs.nixlore.dev>
In-Reply-To: <110559@nixpkgs.nixlore.dev>
References: <110559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110559#issuecomment-766518238
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, in case anybody comes across this: you need to stop the `.path` unit: `# systemctl stop wireguard-wg0.path` (as implied by the message "Warning: Stopping wireguard-wg1.service, but it can still be activated by: wireguard-wg1.path").
