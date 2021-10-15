From: "fightingdreamer" <fightingdreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set a proper default value for `services.resolved.fallbackDns`
Date: Fri, 15 Oct 2021 16:16:47 +0000
Message-ID: <114114.c944426967@nixpkgs.nixlore.dev>
In-Reply-To: <114114@nixpkgs.nixlore.dev>
References: <114114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114114#issuecomment-944426967
X-GitHub-Login: fightingdreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.resolved.fallbackDns` set to empty value is not empty, it affects `21.05`.

For me it's security issue, I don't want my server to contact public DNS without being explicitly allowed to do so.
