From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Tue, 22 Mar 2022 08:14:53 +0000
Message-ID: <163066.c1074861845@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1074861845
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, while switching to Pipewire is nice, I really don't think that justifies breaking people's mixed PW/Pulse setups. Please test the fix in #165231 if you're affected (and make sure you disable Pipewire beforehand).
