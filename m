From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: fixed installing of languages
Date: Thu, 07 Dec 2023 16:25:42 +0000
Message-ID: <241542.c1845650311@nixpkgs.nixlore.dev>
In-Reply-To: <241542@nixpkgs.nixlore.dev>
References: <241542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241542#issuecomment-1845650311
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sinavir yes you are right, there is no `languages` folder in the wordpress zip file. Now I wonder if the previous code worked because it was copying the language folders into the `languages` folder instead of their contents (.mo files). I think the language part should me made optional. If you found something out you can open a PR and set me as a reviewer.
