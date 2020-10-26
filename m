From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: use opencv4
Date: Mon, 26 Oct 2020 16:52:58 +0000
Message-ID: <101227.c716682195@nixpkgs.nixlore.dev>
In-Reply-To: <101227@nixpkgs.nixlore.dev>
References: <101227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101227#issuecomment-716682195
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was going to just go to whatever reference pages Wolfram has for OpenCV and run whatever examples are there. I suspect that will be fine?
> 
> There is [an example](https://reference.wolfram.com/language/LibraryLink/tutorial/ImageProcessing.html) from Wolfram, and it uses the C language, but the C interface is only available in OpenCV 2. OpenCV 4 provides only C++ interfaces. In this example, OpenCV is used as an external library, so it should be possible to rewrite it in C++ instead, and it should work as long as the `opencv4` package works, but I do not have time to test that.
> 
> Also, there is a bundled OpenCV library in directory `libexec/Mathematica/SystemFiles/Links/OpenCVLink/LibraryResources/Linux-x86-64` of the installation directory, but it has no public definitions. Any use of this library also suits the testing purpose.

Sorry, I have not had time to look into this yet. I will try to get to it in the next few days.
