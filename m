From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagger: init at 2022.10.3
Date: Fri, 14 Oct 2022 12:59:45 +0000
Message-ID: <195833.c1278976316@nixpkgs.nixlore.dev>
In-Reply-To: <195833@nixpkgs.nixlore.dev>
References: <195833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195833#issuecomment-1278976316
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I will prefer only do rename when the binary name is ambiguous enough (e.g. `cli`). RDNN package name is quite common is in GNOME ecosystem (e.g. you can grep for `mainProgram = "com.github`) and I guess it will be nice to ship the name as-is when possible to ensure what user runs is consistent on every distro, not to break desktop files and respect upstream wishes.
