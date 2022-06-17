From: "jacobtolar" <jacobtolar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bintray/JCenter are going offline on 1st of May
Date: Fri, 17 Jun 2022 22:17:40 +0000
Message-ID: <111896.c1159274197@nixpkgs.nixlore.dev>
In-Reply-To: <111896@nixpkgs.nixlore.dev>
References: <111896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111896#issuecomment-1159274197
X-GitHub-Login: jacobtolar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this should have been resolved. I believe the update you've quoted ONLY is for JCenter, NOT for Bintray ( these were separate services). AFAIK Bintray doesn't work. Most of the references in the issue description are still on master and would presumably fail.

E.g. for groovy: 
```
$ wget 'http://dl.bintray.com/groovy/maven/apache-groovy-binary-3.0.7.zip'
--2022-06-17 16:05:05--  http://dl.bintray.com/groovy/maven/apache-groovy-binary-3.0.7.zip
Resolving dl.bintray.com (dl.bintray.com)... 52.37.4.56, 34.215.50.170
Connecting to dl.bintray.com (dl.bintray.com)|52.37.4.56|:80... connected.
HTTP request sent, awaiting response... 502 Bad Gateway
2022-06-17 16:05:05 ERROR 502: Bad Gateway.
```

From: https://jfrog.com/blog/into-the-sunset-bintray-jcenter-gocenter-and-chartcenter/

```
What happens to my data after Bintray is sunset?

All of the data on Bintray is available for download through May 1st and we encourage you to transfer it out. JFrog will begin deleting data several weeks after the official sunset date and will not retain any Bintray data after that.
```
