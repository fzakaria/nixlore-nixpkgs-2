From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppStream data missing from Firefox packages
Date: Thu, 05 Jan 2023 13:41:20 +0000
Message-ID: <209116.c1372229169@nixpkgs.nixlore.dev>
In-Reply-To: <209116@nixpkgs.nixlore.dev>
References: <209116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209116#issuecomment-1372229169
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora forked the appdata and they keep in in their source repo. It is also out of sync with that of firefox upstream.

https://src.fedoraproject.org/rpms/firefox/blob/rawhide/f/firefox.appdata.xml.in

We are likely going to copy & envsubst the appdata.xml.in in the source repo. Just need to get finished with python-updates and then … maybe after the weekend.
