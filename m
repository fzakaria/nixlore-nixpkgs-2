From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix build input propagation
Date: Mon, 15 Mar 2021 20:59:11 +0000
Message-ID: <116317.c799747843@nixpkgs.nixlore.dev>
In-Reply-To: <116317@nixpkgs.nixlore.dev>
References: <116317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116317#issuecomment-799747843
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would personally keep it like this for now as it doesn't seem that it broke anything else. But if somebody could explain this to me that would be great. I thought grpc would link to whatever libraries it wants and create a library (.so) then. Then you link to that library in e.g. mumble and create an executable. This should work fine without having mumble to know about the dependencies of grpc. But why is that not the case here? And what does propagatedBuildInputs do then?
