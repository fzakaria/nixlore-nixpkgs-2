From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opencl regression: `OCL_ICD_VENDORS` not setup anymore?
Date: Fri, 07 Jan 2022 17:00:25 +0000
Message-ID: <153865.c1007571151@nixpkgs.nixlore.dev>
In-Reply-To: <153865@nixpkgs.nixlore.dev>
References: <153865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153865#issuecomment-1007571151
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry... Do you know who I may ping for opencl issues? (I'm going to report another issue)

Concerning your fix, I have no idea. I guess the module can always define `OCL_ICD_VENDORS=/run/opengl-driver/etc/OpenCL/vendors` and that should do the trick, no idea if it's the recommended way to proceed.
