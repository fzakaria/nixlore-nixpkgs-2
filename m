From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Processes started by cross emulator can't exec other binaries (?)
Date: Tue, 19 Apr 2022 19:01:18 +0000
Message-ID: <119885.c1102985783@nixpkgs.nixlore.dev>
In-Reply-To: <119885@nixpkgs.nixlore.dev>
References: <119885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119885#issuecomment-1102985783
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can really solve this in nixpkgs. However, there's a new tool called makeBinaryWrapper in our toolbox which may help with this situation.
