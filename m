From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: cannot render "selected zone"
Date: Tue, 28 Mar 2023 23:14:23 +0000
Message-ID: <223654.c1487725145@nixpkgs.nixlore.dev>
In-Reply-To: <223654@nixpkgs.nixlore.dev>
References: <223654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223654#issuecomment-1487725145
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the rendering happens even though it says that it crashed. To select the area to export, [here are the methods](https://video.stackexchange.com/questions/22897/in-kdenlive-how-to-select-an-area-for-render).
The dump seems to point to libQt5DBus.so.5, just like in https://github.com/NixOS/nixpkgs/issues/220168, which is reported to Qt at https://bugreports.qt.io/browse/QTBUG-112258
