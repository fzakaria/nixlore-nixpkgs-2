From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Add submissions option for postfix and test
Date: Mon, 06 Jul 2020 01:32:43 +0000
Message-ID: <91691.c653971944@nixpkgs.nixlore.dev>
In-Reply-To: <91691@nixpkgs.nixlore.dev>
References: <91691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91691#issuecomment-653971944
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking for a solution to this. Thanks for looking into it! I deployed it to my server and it works as expected. The only problem I noticed was some options missing from the submissionsOptions, because the nixos-mailserver module only sets the submissionOptions, but this can be easily added over there.
