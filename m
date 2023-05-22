From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-emoji: promises inexistent black-and-white version
Date: Mon, 22 May 2023 11:22:52 +0000
Message-ID: <221181.c1557043196@nixpkgs.nixlore.dev>
In-Reply-To: <221181@nixpkgs.nixlore.dev>
References: <221181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221181#issuecomment-1557043196
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the black and white font hidden behind an API? Is it legal to expose the hidden URL including the hash in Nixpkgs? I doubt that. Where do we check this? Does the hidden URL change (i.e., is it created "on demand"?).

With respect to the code in the NUR, I have the following suggestions/questions:
- google -> Google (description)
- Why do you define all variables in the `let` expression when you only inherit them or use them once?
