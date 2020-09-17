From: "jfaure" <jfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J addons
Date: Thu, 17 Sep 2020 17:16:47 +0000
Message-ID: <97940.c694376658@nixpkgs.nixlore.dev>
In-Reply-To: <97940@nixpkgs.nixlore.dev>
References: <97940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97940#issuecomment-694376658
X-GitHub-Login: jfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well in the meantime I've solved my immediate problem, by modifying the SystemFolders_j_ variable
eg. `SystemFolders_j_ =: ('addons' ; '/home/jamie/j64-901-user/addons') , SystemFolders_j_`
which allows J to find and install addons outside the /nix/store.

Also noteworthy is that invoking j with `jconsole -jprofile myprofile.ijs` allows one to override anything on startup
@7c6f434c
