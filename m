From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwufetch: Aborts with buffer overflow
Date: Fri, 22 Sep 2023 18:33:58 +0000
Message-ID: <256531.c1731880844@nixpkgs.nixlore.dev>
In-Reply-To: <256531@nixpkgs.nixlore.dev>
References: <256531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256531#issuecomment-1731880844
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buffer overflow due to the contents of the `SHELL` environment variable. Try `SHELL=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa uwufetch`. 
Affected line https://github.com/TheDarkBug/uwufetch/blob/c11c487711491de08795afe76bd1cc8aeab85ec4/fetch.c#L699
Nothing to do with https://github.com/TheDarkBug/uwufetch/issues/235
