From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 23 Oct 2024 15:43:20 +0000
Message-ID: <230623.c2432679771@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2432679771
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I revisited building a derivation for the wazuh-agent last night, this time seeing if we can avoid copying to `workingDirectory`. Kept getting `Makefile error 6` when it got to cJSON, or even seemingly not reaching build phase at all. I'm not well versed in debugging Makefiles. Will check this out! @paulvictor
