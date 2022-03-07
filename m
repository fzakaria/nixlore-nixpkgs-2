From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: howard-hinnant-date: CMake configuration points to `out` instead of `dev` for includes
Date: Mon, 07 Mar 2022 23:16:49 +0000
Message-ID: <163212.c1061239091@nixpkgs.nixlore.dev>
In-Reply-To: <163212@nixpkgs.nixlore.dev>
References: <163212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163212#issuecomment-1061239091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$<INSTALL_INTERFACE:include>` should be `$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>` in https://github.com/HowardHinnant/date/blob/9ea5654c1206e19245dc21d8a2c433e090c8c3f5/CMakeLists.txt#L66
