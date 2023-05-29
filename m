From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Mon, 29 May 2023 04:11:53 +0000
Message-ID: <207115.c1566500382@nixpkgs.nixlore.dev>
In-Reply-To: <207115@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#issuecomment-1566500382
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley: I've posted my configs for a freeipa-server (docker) and an ipa-tuura (https://github.com/freeipa/ipa-tuura) instance. The ipa-tuura instance is an ipa client (using the module in this PR), and also has an auto-enroll service (see systemd.services.init-sssd). Let me know what you think. 

https://gist.github.com/s1341/125b95ddc2edb4f7e174eca1ab217ca6
