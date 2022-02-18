From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.10
Date: Fri, 18 Feb 2022 15:49:53 +0000
Message-ID: <160548.c1044733971@nixpkgs.nixlore.dev>
In-Reply-To: <160548@nixpkgs.nixlore.dev>
References: <160548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160548#issuecomment-1044733971
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz sounds good re #32823. I think I got all the issues worked out here. There were some fixed derivation hash issues (I think stemming from including `keepDotGit`, which I thought I needed to deal with the Makefile, but turned out to be unnecessary). Let me know if there's anything else that needs to go here! Thanks!
