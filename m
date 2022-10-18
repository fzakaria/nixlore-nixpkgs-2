From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create reproducible .fmt files
Date: Tue, 18 Oct 2022 18:20:44 +0000
Message-ID: <196435.c1282827762@nixpkgs.nixlore.dev>
In-Reply-To: <196435@nixpkgs.nixlore.dev>
References: <196435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196435#issuecomment-1282827762
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/nix/store/h374kiml5r1gviflbdmgn75001p4dj5j-reproducible_exception_strings.patch.drv` doesn't build for me
```
error: Normalized patch '/private/tmp/nix-build-reproducible_exception_strings.patch.drv-0/patch' is empty (while the fetched file was not)!
Did you maybe fetch a HTML representation of a patch instead of a raw patch?
Fetched file was:
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html><head>
<link rel="icon" href="/favicon.png">
<title>#1009196 - texlive-binaries: Reproducible content of .fmt files - Debian Bug report logs</title>
<meta http-equiv="Content-Type" content="text/html;charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="/css/bugs.css" type="text/css">

<link rel="canonical" href="&lt;a href=&quot;bugreport.cgi?bug=1009196&quot;&gt;1009196&lt;/a&gt;">
<script type="text/javascript">
<!--
function toggle_infmessages()
{
        allDivs=document.getElementsByTagName("div");
        for (var i = 0 ; i < allDivs.length ; i++ )
        {
                if (allDivs[i].className == "infmessage")
                {
                        allDivs[i].style.display=(allDivs[i].style.display == 'none' | allDivs[i].style.display == '') ? 'block' : 'none';
                }
        }
}
-->
</script>
</head>
<body>
<h1>Debian Bug report logs - 
<a href="mailto:1009196@bugs.debian.org">#1009196</a><br>
texlive-binaries: Reproducible content of .fmt files</h1>
<div class="versiongraph"><a href="version.cgi?collapse=1;absolute=0;package=texlive-binaries;info=1;found=texlive-bin%2F2021.20210626.59705-1">
<div class="pkginfo">
  <p>Package:
     <a class="submitter" href="pkgreport.cgi?package=texlive-binaries">texlive-binaries</a>;
Maintainer for <a href="pkgreport.cgi?package=texlive-binaries">texlive-binaries</a> is <a href="pkgreport.cgi?maint=debian-tex-maint%40lists.de

</div>
```
