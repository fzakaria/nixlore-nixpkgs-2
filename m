From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 03 Jan 2023 19:32:16 +0000
Message-ID: <208379.c1370148625@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1370148625
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build part sounds great! For the second part, do Gtk.jl apps work then without the wrapper args (I had a wrapped julia using `wrapGAppsHook`)?

The honest answer is: I don't know and have no clue how to use it. I tried to build `ImageView` and tried to run the example on the home page https://github.com/JuliaImages/ImageView.jl.
I can display an image, but then as soon as I move the pointer on the image it seg. fault :-( I have no clue if this is related to the fact that I'm running on Wayland or not. The error is the same as discussed here https://github.com/swaywm/wlroots/issues/2032.
