From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Konsole's default profile is read-only
Date: Thu, 05 Aug 2021 01:52:32 +0000
Message-ID: <132715.c893101313@nixpkgs.nixlore.dev>
In-Reply-To: <132715@nixpkgs.nixlore.dev>
References: <132715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132715#issuecomment-893101313
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you by chance change the default profile in settings -> manage profiles? Select the profile you want and say "Set as default"
![Screenshot from 2021-08-04 21-44-20](https://user-images.githubusercontent.com/53281855/128277959-a5b99b6a-6cd8-4349-bf89-46a2d9a48f03.png)

PS: while testing this I had a few issues (I think its how kde programs manage settings and I have similar problems with kde programs). My steps to reliably change any settings (including krunner's) is to change the settings and then close the application and reopen. Just opening a new instance upon changing the settings never seems to work for me
