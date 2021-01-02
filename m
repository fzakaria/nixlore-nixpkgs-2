From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reach back to upstream on .pc file breakage from systemd/systemd#17009
Date: Sat, 02 Jan 2021 03:05:45 +0000
Message-ID: <106351.c753422834@nixpkgs.nixlore.dev>
In-Reply-To: <106351@nixpkgs.nixlore.dev>
References: <106351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106351#issuecomment-753422834
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see... the usecase of "let's not pull in Systemd just for a pkg-configs file" didn't cross my mind. And it makes sense as you might want to avoid rebuild in those cases. Didn't think of that.

Thanks for the clarification. It's clear to me now.
