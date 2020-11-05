From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 06:18:37 +0000
Message-ID: <102306.r523952594@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#pullrequestreview-523952594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I had a look at all 121 files. To move this forward, could you move all the changes done to apple sdk frameworks in a seperate PR? I would like to get them reviewed by darwin maintainers. I added a lot of comments regarding moving stuff away from patching to pytestCheckHook under the assumption that pytest works with pyobjc, correct me here if I am wrong.
