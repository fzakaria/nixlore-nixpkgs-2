From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 31 Aug 2021 03:17:52 +0000
Message-ID: <130380.c908864994@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-908864994
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The epiphany tab fix was postponed, I will still wait for the 6.0.1 blog post (the post should be available in 1-2 days).

> what does that mean exactly?

If you open appcenter for the first time and *immediately* click into a category, it will tell you `No Apps Found`. To reproduce this, delete `~/.cache/io.elementary.appcenter` before you open appcenter.

> Another issue i noticed some time ago is that the current date on the calendar in the wingpanel is not updated. It stays on the date the computer was started.

- https://github.com/elementary/wingpanel-indicator-datetime/issues/253

> Also, when i connect to a windows share in files app and select "Remember this password", it is not saved. That worked in elementary 5.

I was not able to test this currently, can you reproduce this with nautilus (though I am not sure if nautilus has similar thing) then reproduce this on elementary OS 6 (maybe open some issues upstream if you are sure this is a elementary-file issue)?
