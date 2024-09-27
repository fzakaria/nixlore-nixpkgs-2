From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Empty Files on chunked uploads
Date: Fri, 27 Sep 2024 15:28:30 +0000
Message-ID: <252980.c2379547853@nixpkgs.nixlore.dev>
In-Reply-To: <252980@nixpkgs.nixlore.dev>
References: <252980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252980#issuecomment-2379547853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the nextcloud docs say this https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/big_file_upload_configuration.html#nginx about fastcgi_request_buffering and I could only find https://github.com/nextcloud/server/issues/7993 about chunked_transfer_encoding.

There seems to be issues with fastcgi_request_buffering, too https://github.com/nextcloud/server/issues/7995#:~:text=changing%20fastcgi_request_buffering%20off%20to%20fastcgi_request_buffering%20on%20solves%20the%20issue%20but%20this%20is%20not%20an%20option%20for%20large%20streamed%20files but they set it for apache somewhat recently https://github.com/nextcloud/server/pull/45035
