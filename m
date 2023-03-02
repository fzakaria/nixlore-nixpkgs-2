From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microdude: init at 2.3
Date: Thu, 02 Mar 2023 09:42:21 +0000
Message-ID: <219003.c1451578589@nixpkgs.nixlore.dev>
In-Reply-To: <219003@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003#issuecomment-1451578589
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more digging, it seems that, since I remove the call to `python3 setup.py install` (avoiding all sorts of distutils and setuptools chaos), I need to reinstate the behaviour of including the `resources/*` dir in the output, in order for the executable to be able to import its modules. How I do that is eluding me...
