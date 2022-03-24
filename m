From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: Device select Vulkan layer appears to be missing
Date: Thu, 24 Mar 2022 20:37:50 +0000
Message-ID: <165616.c1078230079@nixpkgs.nixlore.dev>
In-Reply-To: <165616@nixpkgs.nixlore.dev>
References: <165616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165616#issuecomment-1078230079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, if you happen to mix versions too far away between /run/opengl-driver (i.e. commit from the OS) and the running package using the driver, you may get into similar trouble.
