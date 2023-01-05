From: "ChengduLittleA" <ChengduLittleA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Our Paint
Date: Thu, 05 Jan 2023 01:29:32 +0000
Message-ID: <208940.c1371631538@nixpkgs.nixlore.dev>
In-Reply-To: <208940@nixpkgs.nixlore.dev>
References: <208940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208940#issuecomment-1371631538
X-GitHub-Login: ChengduLittleA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put the font folder directly adjacent to the executable should do the trick. There are 11 different relative/absolute paths that laGUI will search for its fonts. I will update the font configuration. In the source code... But I designed our paint to be portable so the font should come along with the software package (later I will include more custom font for icons). See my appimage for example
