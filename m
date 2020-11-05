From: "felix-andreas" <felix-andreas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Thu, 05 Nov 2020 16:04:52 +0000
Message-ID: <102664.c722472061@nixpkgs.nixlore.dev>
In-Reply-To: <102664@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#issuecomment-722472061
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh hi @andreasfelix, I recall some of your contributions in the elementary community. Cool to see u here, I maintain pantheon and vala here.

Yeees, hi there 👋 Thanks for the fast and detailed reply!

I incorporate your suggestion with the update script and also added you as additional maintainer.

>  gnome-builder support would be cool 

done

> It adds the following native dependencies https://github.com/benwaffle/vala-language-server/blob/master/plugins/gnome-builder/meson.build#L7

Is it save to assume that `sh` is available? I added the dash shell dependency for now.
