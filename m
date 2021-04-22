From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyboard stops working for 50 minutes
Date: Thu, 22 Apr 2021 19:55:45 +0000
Message-ID: <118954.c825143160@nixpkgs.nixlore.dev>
In-Reply-To: <118954@nixpkgs.nixlore.dev>
References: <118954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118954#issuecomment-825143160
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if evtest see's the input coming in, the it must be related to your window manager , or X server, or changing window focus. It's going to be hard one to debug.. Is there anyway to increase debug levels in the software, seeing any buffer sizes of incoming input might be useful too.

this looks handy code.

https://gist.github.com/javiercantero/7753445

https://www.x.org/wiki/Events/XDC2015/Program/tissoires_input_debug_tools.html

there are some tools in there where you can record and replay keyboard events at various different layers..

might help in debugging and reproducing the problem reliably...
