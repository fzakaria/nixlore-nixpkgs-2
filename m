From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modules opening firewall ports by default
Date: Tue, 14 Dec 2021 17:25:00 +0000
Message-ID: <149889.c993808601@nixpkgs.nixlore.dev>
In-Reply-To: <149889@nixpkgs.nixlore.dev>
References: <149889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149889#issuecomment-993808601
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of Hadoop, any deployment would need multiple nodes  communicating with each other by default. Although I do agree with printing a warning at evaluation, as this behavior goes against the convention.

I'm working on adding more features to the hadoop module. I should be done with those in about a month. I'll add the firewall warning and a few other minor changes along with that PR.
