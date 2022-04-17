From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardware/nvidia: stricter constraints on PCI bus-id.
Date: Sun, 17 Apr 2022 13:32:39 +0000
Message-ID: <140539.c1100876139@nixpkgs.nixlore.dev>
In-Reply-To: <140539@nixpkgs.nixlore.dev>
References: <140539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140539#issuecomment-1100876139
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should rework this. The default value does not match the regex and is causing evaluation failures.
