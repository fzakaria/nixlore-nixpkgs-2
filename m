From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Wed, 20 Jul 2022 10:52:12 +0000
Message-ID: <181990.c1190126457@nixpkgs.nixlore.dev>
In-Reply-To: <181990@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#issuecomment-1190126457
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deno build took ages but finally finished

![macbuild](https://user-images.githubusercontent.com/9866621/179964985-8724bc9f-c988-4d14-8fa3-19a2d686569a.png)


Running their ffi test bench worked fine (I had to copy our deno into target/debug since that's how it resolves the test dylib)

![macbench](https://user-images.githubusercontent.com/9866621/179964823-5a7e5560-8fc5-4542-9998-a00d7cac7d98.png)
