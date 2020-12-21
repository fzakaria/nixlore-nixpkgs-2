From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: manually activate dlm.service
Date: Mon, 21 Dec 2020 14:37:02 +0000
Message-ID: <107294.c749005404@nixpkgs.nixlore.dev>
In-Reply-To: <107294@nixpkgs.nixlore.dev>
References: <107294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107294#issuecomment-749005404
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely the cleaner way to do this. 

One thing though - the `ACTION` part should be `ACTION!="remove"` ref https://lwn.net/Articles/837033/
