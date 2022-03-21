From: "brian-dawn" <brian-dawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: realsense-viewer
Date: Mon, 21 Mar 2022 19:04:13 +0000
Message-ID: <165140.c1074302915@nixpkgs.nixlore.dev>
In-Reply-To: <165140@nixpkgs.nixlore.dev>
References: <165140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165140#issuecomment-1074302915
X-GitHub-Login: brian-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

About a year ago I spent some time looking at what this would entail. According to my notes we need to add the libraries mesa, gtk3, glfw, and libGLU. Then we just need to turn on the flags BUILD_GRAPHICAL_EXAMPLES and BUILD_GLSL_EXTENSIONS.

I don't have much time these days to package it up, but hopefully this is helpful to someone!
