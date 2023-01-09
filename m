From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create-elm-app: error when trying to start development server
Date: Mon, 09 Jan 2023 08:11:30 +0000
Message-ID: <209668.c1375243702@nixpkgs.nixlore.dev>
In-Reply-To: <209668@nixpkgs.nixlore.dev>
References: <209668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209668#issuecomment-1375243702
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried `npm install create-elm-app` and running the server produces the same error with NodeJS 18 & 16 (but works with 14). It looks like [it’s an upstream bug](https://github.com/halfzebra/create-elm-app/issues/604). Feel free to close this issue.
