From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Markdown blockquotes does not work in documentation
Date: Mon, 03 Jul 2023 19:12:35 +0000
Message-ID: <154072.c1619028411@nixpkgs.nixlore.dev>
In-Reply-To: <154072@nixpkgs.nixlore.dev>
References: <154072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154072#issuecomment-1619028411
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's not a bug. the spec you link shows that the newline is duplicated in the html output, but that doesn't create a line break. if you want linebreaks you need to terminate the preceding lines with double space or `\`.
