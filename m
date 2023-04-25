From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie-desktop crashes when searching in budgie menu
Date: Tue, 25 Apr 2023 14:45:18 +0000
Message-ID: <228142.c1521918145@nixpkgs.nixlore.dev>
In-Reply-To: <228142@nixpkgs.nixlore.dev>
References: <228142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228142#issuecomment-1521918145
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And now I am on 45d0a21ce60a3a7b9a80a514b17496bd40d01a96, which has glib 2.74 (830de34f05ba01959cec62a6e47e91547b07fc66 has 2.76). This is going to be weird because with G_SLICE=always-malloc I also cannot reproduce the crash (budgie-desktop 10.7.1), so probably not related to the slice allocator.


Edit: and it's vala 0.56.4 on 45d0a21ce60a3a7b9a80a514b17496bd40d01a96 (no crash) and 0.56.6 on 830de34f05ba01959cec62a6e47e91547b07fc66 (crash)
