From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway with "exec" command would lost some env variables like GTK_IM_MODULE
Date: Sat, 16 Jan 2021 16:22:54 +0000
Message-ID: <109542.c761590748@nixpkgs.nixlore.dev>
In-Reply-To: <109542@nixpkgs.nixlore.dev>
References: <109542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109542#issuecomment-761590748
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably similar to https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-753851568. Given that `bash --login` fixes it I assume that you're using a graphical display/login manager to start Sway? In that case #109546 would be what's needed (I just created that issue since this already came up a couple of times and apparently we still had no dedicated issue for it).
