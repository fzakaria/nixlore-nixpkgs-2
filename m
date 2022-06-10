From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Comment.nvim doesn't work when lazyloaded
Date: Fri, 10 Jun 2022 00:34:27 +0000
Message-ID: <177092.c1151749246@nixpkgs.nixlore.dev>
In-Reply-To: <177092@nixpkgs.nixlore.dev>
References: <177092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177092#issuecomment-1151749246
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm unable to reproduce using the same commit (latest unstable) and just the basic setup `require('Comment').setup()`. 

Perhaps there is some interaction with other plugins with the same keymap? (i'm not too sure). But one think you could try is disable all other plugins and see if the problem still exists
