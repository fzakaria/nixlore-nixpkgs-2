From: "EXtremeExploit" <EXtremeExploit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Wed, 12 Oct 2022 13:33:52 +0000
Message-ID: <195556.c1276182932@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1276182932
X-GitHub-Login: EXtremeExploit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be nice, thanks! Checking for the presence of any files (or a CMakeLists.txt if you call into those via add_subdirectory) should be enough

unfortunately this is not possible, some externals are not git submodules and also some don't have CMake support, its just a header file and that's it, examples are miniz, cli11 and some others more i can't remember. Just checking if the file count of modules is not 0 should be enough afaik.
