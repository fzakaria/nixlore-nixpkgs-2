From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma/wayland: pasting images does not work
Date: Mon, 06 Sep 2021 16:23:54 +0000
Message-ID: <122863.c913757900@nixpkgs.nixlore.dev>
In-Reply-To: <122863@nixpkgs.nixlore.dev>
References: <122863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122863#issuecomment-913757900
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Qt bug, they're filling all the mimetypes with bmp data, so images copied from Qt applications will be pasted only to other Qt applications that support proprietary application/x-qt-image mime type (that is actually bmp).
https://codereview.qt-project.org/c/qt/qtwayland/+/366769
