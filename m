From: "sonnyp" <sonnyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Mon, 27 Feb 2023 23:28:03 +0000
Message-ID: <208866.c1447278237@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1447278237
X-GitHub-Login: sonnyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If running workbench outside of a sandbox environment is a concern, I think you should indeed make a more detailed warning or eventually consider the exit/error if not running in a sandbox.

Thanks for the feedback – I will proceed with that and let users know of the risks.

> While we get the initial concern, workbench is a free software licensed under the GPL license. According to that, there's not much we (nor you) can do to prevent people redistributing workbench as they please.

I am aware of Workbench license and its conditions. This isn't a licensing issue.

Who is "we"? Just like with aur - my request is directed at the packager.

> We can only assume that people read the related warning on the upstream repo before installing workbench from the AUR.

If packagers don't – it's hard to assume users will.

I won't insist further.

---

Side note: Let's please not turn this into a drama/crusade :pray: 

This is a very practical request that has the best interests of users in mind. 

I am hopeful packagers can see and share that.

If anyone is willing to brainstorm/collaborate on making non-flatpak Workbench safe for all – you are welcome to file an issue.
