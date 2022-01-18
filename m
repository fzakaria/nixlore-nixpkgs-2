From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Tue, 18 Jan 2022 23:30:38 +0000
Message-ID: <155522.c1015927985@nixpkgs.nixlore.dev>
In-Reply-To: <155522@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#issuecomment-1015927985
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a commit [here](https://github.com/Julow/nixpkgs/tree/single_line_str_wireguard) for the specific option but I notice that many options in wireguard are supposed to be single line.

I guess it's easier to impose an option type everywhere than it is to ban string concatenations. But perhaps the wireguard case should be discussed a bit more. Other solutions might be to trim the end of strings more often or always or to have a `concatLines` function that asserts that every lines don't contain any `\n`.
