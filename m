From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Tue, 01 Aug 2023 19:32:18 +0000
Message-ID: <238323.c1660956162@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1660956162
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode @tjni @sternenseemann could you guys have another look at this? I don't want to rebase and resolve conflicts again.

As for the assertions, I'm not sure what exactly to check for. That stage 2 uses postLinkSignHook from stage 1?
