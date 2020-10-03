From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Sat, 03 Oct 2020 21:25:56 +0000
Message-ID: <91121.c703166697@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-703166697
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man I forgot to update the dns records first so it failed to enable ssl for three subdomains (letsencrypt). After I fixed that I got "Error creating new order :: too many failed authorizations recently: see https://letsencrypt.org/docs/rate-limits/" 

> There is a Failed Validation limit of 5 failures per account, per hostname, per hour. [...] Exceeding the Failed Validations limit is reported with the error message too many failed authorizations recently.

This doesn't make sense. Do you know whether there are multiple attempts and if how you can disable that?
