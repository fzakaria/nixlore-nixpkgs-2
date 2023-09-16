From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 21:06:16 +0000
Message-ID: <253711.c1722316276@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1722316276
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about that ratarmount run error. That looks like a generic cffi issue. I can't be the first one to encounter it. Luckily, lzmaffi has been removed as a dependency anyway, I forgot about that. I will remove it from this PR and hope it works then because I cannot reproduce the error.
