From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: use opencv4
Date: Thu, 29 Oct 2020 23:48:17 +0000
Message-ID: <101227.c719087125@nixpkgs.nixlore.dev>
In-Reply-To: <101227@nixpkgs.nixlore.dev>
References: <101227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101227#issuecomment-719087125
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I actually won't be able to provide any help with this due to a lack of time, sorry! 

@herberteuler do you have an explanation about why `opencv` needs to be included in the `buildInputs` at all? It seems that the documentation that we cited claims that they are external libraries. I haven't tried removing it and building though, so it very well might not work if removed.
