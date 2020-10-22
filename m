From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: mkRemovedOptionModule: warning instead of error
Date: Thu, 22 Oct 2020 18:27:20 +0000
Message-ID: <101408.c714677586@nixpkgs.nixlore.dev>
In-Reply-To: <101408@nixpkgs.nixlore.dev>
References: <101408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101408#issuecomment-714677586
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I agree with @globin here.  There are lots of ways an updated module can break your configuration.  See for example the dbus change here which might break if you start dbus manually (as you had to before, if you had an uncommon configuration).

Is there maybe an easy way to only set an option if it is defined?  This would at least help me with my current issue.
