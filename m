From: "sylk0s" <sylk0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-rover: init at 2023.2-EAP
Date: Fri, 15 Sep 2023 16:08:03 +0000
Message-ID: <255171.c1721523435@nixpkgs.nixlore.dev>
In-Reply-To: <255171@nixpkgs.nixlore.dev>
References: <255171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255171#issuecomment-1721523435
X-GitHub-Login: sylk0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After poking around with expanding macros, It's giving a different error than the one from that issue you mentioned, but it's still not working. 

![20230915_12h05m00s_grim](https://github.com/NixOS/nixpkgs/assets/68135816/ca738852-af8a-499e-ad0e-28d72ea74373)

My thoughts are generally that the IDE is still in an open early access stage, and so bugs are to be expected all around, so I'm not *as* worried about trying to patch every thing wrong with it for now... may be better to wait until the IDE is closer to full release?

It's also a different error, so maybe there's something else wrong with it as well? Could you try to replicate the same error that intellij-rust was giving?
